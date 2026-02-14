% Exercise 1
% 1. Create a matrix with numbers of the magic square of size 4 (use magic command).
M = magic(4);
disp(M)

% 2. Count the sum of the elements in each row, column, and both diagonals.
% 3. Display the results.
rowSums = sum(M, 2);
disp(rowSums)

colSums = sum(M, 1);
disp(colSums)

mainDiagSum = sum(diag(M));
secDiagSum  = sum(diag(fliplr(M)));
disp(mainDiagSum);
disp(secDiagSum);

% 4. What is the property of the output numbers?
% All the numbers are eqaul both for rows and columns

% 5. Make the size of your matrix controllable and repeat automatically steps 1-4 for sizes from 2 to 5 (use loops for this!).
function magic_matrix(n)
    M = magic(n);
    rowSums = sum(M, 2);
    colSums = sum(M, 1);
    fprintf('Row sums:\n');
    disp(rowSums);
    fprintf('Column sums:\n');
    disp(colSums);
    mainDiagSum = sum(diag(M));
    secDiagSum  = sum(diag(fliplr(M)));
    fprintf('Main diagonal sum: %d\n', mainDiagSum);
    fprintf('Secondary diagonal sum: %d\n', secDiagSum);
end

for n = 2:5
    magic_matrix(n)
end


%6. Make the computation at point 2 dependent on your choice: i.e., use switch or if conditionals to perform the sum on rows, columns, or diagonals.
function magic_choice(n, choice)
    M = magic(n);

    fprintf('\nMagic matrix of size %d x %d:\n', n, n);
    disp(M)

    switch choice
        case 'rows'
            result = sum(M, 2);
            fprintf('Sum of rows:\n');
            disp(result)

        case 'columns'
            result = sum(M, 1);
            fprintf('Sum of columns:\n');
            disp(result)

        case 'diagonals'
            mainDiagSum = sum(diag(M));
            secDiagSum  = sum(diag(fliplr(M)));
            fprintf('Main diagonal sum: %d\n', mainDiagSum);
            fprintf('Secondary diagonal sum: %d\n', secDiagSum);

        otherwise
            error('Invalid choice. Use: rows, columns, or diagonals.');
    end
end